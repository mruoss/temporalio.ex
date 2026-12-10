defmodule Temporal.Api.Enums.V1.StreamIdConflictPolicy do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "temporal.api.enums.v1.StreamIdConflictPolicy",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :STREAM_ID_CONFLICT_POLICY_UNSPECIFIED, 0
  field :STREAM_ID_CONFLICT_POLICY_FAIL, 1
  field :STREAM_ID_CONFLICT_POLICY_USE_EXISTING, 2
end

defmodule Temporal.Api.Enums.V1.StreamErrorReason do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "temporal.api.enums.v1.StreamErrorReason",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :STREAM_ERROR_REASON_UNSPECIFIED, 0
  field :STREAM_ERROR_REASON_NOT_FOUND, 1
  field :STREAM_ERROR_REASON_EXPIRED, 2
  field :STREAM_ERROR_REASON_FENCED, 3
  field :STREAM_ERROR_REASON_FORMAT_TOO_NEW, 4
  field :STREAM_ERROR_REASON_OFFSET_TOO_HIGH, 5
  field :STREAM_ERROR_REASON_TOO_LARGE, 6
  field :STREAM_ERROR_REASON_INVALID_ARGUMENT, 7
  field :STREAM_ERROR_REASON_STORE_UNAVAILABLE, 8
  field :STREAM_ERROR_REASON_UNSUPPORTED, 9
  field :STREAM_ERROR_REASON_ALREADY_EXISTS, 10
  field :STREAM_ERROR_REASON_STORE_CORRUPT, 11
end
